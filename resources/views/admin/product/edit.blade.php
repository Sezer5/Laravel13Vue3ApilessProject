    @extends('admin.layouts.adminlayout')
    @section('title')
        Products
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <h2 class="mb-4 fw-bold" style="color: var(--dark-color);">Product Add</h2>
                <div class="card p-4">
                    <div class="col-md-6">
                        <form action="{{ route('admin.product.update', $product->id) }}" method="POST"
                            enctype="multipart/form-data">
                            @csrf
                            @method('PUT')
                            <div class="mb-3">
                                <label for="" class="form-label">Name</label>
                                <input type="text" class="form-control @error('name') is-invalid @enderror"
                                    name="name" value="{{ old('name', $product->name) }}"
                                    placeholder="Please enter the name*" />
                                @error('name')
                                    <span class="invalid-feedback"><strong>{{ $message }}</strong></span>
                                @enderror
                            </div>
                            <div class="mb-3">
                                <label for="" class="form-label">Colors</label>
                                <select multiple class="form-select form-select-sm" name="color_id[]">
                                    <option selected>Select colors</option>
                                    @foreach ($colors as $color)
                                        <option value="{{ $color->id }}">{{ $color->name }}</option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="mb-3">
                                <label for="" class="form-label">Description</label>
                                <textarea class="form-control @error('desc') is-invalid @enderror" name="desc" rows="3">{{ $product->desc }}</textarea>
                                @error('desc')
                                    <span class="invalid-feedback"><strong>{{ $message }}</strong></span>
                                @enderror
                            </div>
                            <div class="mb-3">
                                <label for="" class="form-label">Thumbnail</label>
                                <input type="file" class="form-control @error('desc') is-invalid @enderror"
                                    name="thumbnail" />
                                @error('thumbnail')
                                    <span class="invalid-feedback"><strong>{{ $message }}</strong></span>
                                @enderror
                            </div>

                            <div class="mb-3">
                                <button type="submit" class="btn btn-success">
                                    Submit
                                </button>

                            </div>
                        </form>
                    </div>

                </div>
            </div>
        </main>
    @endsection
