    @extends('admin.layouts.adminlayout')
    @section('title')
        Home
    @endsection
    @section('content')
        <main class="p-4">
            <div class="container-fluid">
                <h2 class="mb-4 fw-bold" style="color: var(--dark-color);">Colors</h2>
                <div class="card p-4">
                    <div class="col-md-6">
                        <form action="{{ route('admin.color.update', $color->slug) }}" method="POST">
                            @csrf
                            @method('PUT')
                            <div class="mb-3">
                                <label for="" class="form-label">Name</label>
                                <input type="text" class="form-control @error('name') is-invalid @enderror"
                                    name="name" value="{{ old('name', $color->name) }}"
                                    placeholder="Please enter the name*" />
                                @error('name')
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
